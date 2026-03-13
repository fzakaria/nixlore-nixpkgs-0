From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Fri, 13 Mar 2026 18:25:01 +0000
Message-ID: <499456.r3946168886@nixpkgs.nixlore.dev>
In-Reply-To: <499456@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#pullrequestreview-3946168886
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid it's not the test that's broken here, but the library itself. Trying to run the ["Creating a client" usage example](https://github.com/LonamiWebs/Telethon/tree/v1.42.0?tab=readme-ov-file#creating-a-client) on Python 3.14 raises the same error:

```
RuntimeError: There is no current event loop in thread 'MainThread'.
```
