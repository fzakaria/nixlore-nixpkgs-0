From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Fri, 13 Mar 2026 18:34:48 +0000
Message-ID: <499456.c4057206386@nixpkgs.nixlore.dev>
In-Reply-To: <499456@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#issuecomment-4057206386
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid it's not the test that's broken here, but the library itself. Trying to run the ["Creating a client" usage example](https://github.com/LonamiWebs/Telethon/tree/v1.42.0?tab=readme-ov-file#creating-a-client) on Python 3.14 raises the same error:
> 
> ```
> RuntimeError: There is no current event loop in thread 'MainThread'.
> ```

I replaced the disabled test with disabled for 3.14.
