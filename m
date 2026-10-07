From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2repro: move env variable into env
Date: Wed, 07 Oct 2026 16:38:48 +0000
Message-ID: <571351.r5445400158@nixpkgs.nixlore.dev>
In-Reply-To: <571351@nixpkgs.nixlore.dev>
References: <571351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571351#pullrequestreview-5445400158
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for addressing this. Can you please make the matching change in the update script?

```sh
update-source-version "$attr" "$sourceDateEpoch" --ignore-same-hash --version-key=env.SOURCE_DATE_EPOCH
```
