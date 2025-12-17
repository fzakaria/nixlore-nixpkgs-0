From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.5 -> 0.2.11
Date: Wed, 17 Dec 2025 21:12:40 +0000
Message-ID: <471733.c3667187295@nixpkgs.nixlore.dev>
In-Reply-To: <471733@nixpkgs.nixlore.dev>
References: <471733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471733#issuecomment-3667187295
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, as a temporary workaround, we can return the hook, but disable checking for the mismatched versions using
```bash
    tauriBuildFlags+=(
      "--config"
      "$tauriConfPath"
      "--ignore-version-mismatches"
    )
```

Could you also add a comment next to it notifying that this is a temporary workaround before upstream fixes the mismatch?

Thanks for the PR. I saw the build failure, but I haven't had time to investigate it.
