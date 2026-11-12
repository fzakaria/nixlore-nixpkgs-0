From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.10.15 -> 0.10.16
Date: Thu, 12 Nov 2026 10:22:37 +0000
Message-ID: <586417.r5872760618@nixpkgs.nixlore.dev>
In-Reply-To: <586417@nixpkgs.nixlore.dev>
References: <586417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586417#pullrequestreview-5872760618
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maintainer endorsed update which builds. Sounds good to me. Thanks :)

Changelog can be found here: https://gitlab.com/famedly/conduit/-/releases/v0.10.16
I would suggest adding that link to the meta section:

```
changelog = "https://gitlab.com/famedly/conduit/-/releases/${finalAttrs.src.tag}";
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
