From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.3
Date: Sat, 11 Oct 2025 18:22:42 +0000
Message-ID: <443247.c3393567238@nixpkgs.nixlore.dev>
In-Reply-To: <443247@nixpkgs.nixlore.dev>
References: <443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443247#issuecomment-3393567238
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie Here's update to 2.3.0. ~However, I'm still unable to run the macOS application.~ Now, that I executed the binary within the applications folder, the macOS application starts successfully.

```sh
> open result/Applications/Espanso.app
_LSOpenURLsWithCompletionHandler() failed with error -10810.
```

Completion works fine, though, when starting from the binary.
