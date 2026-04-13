From: "cowburrs" <cowburrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Hangs with all plugins failing to load on nixpkgs unstable
Date: Mon, 13 Apr 2026 13:12:03 +0000
Message-ID: <506354.c4236628521@nixpkgs.nixlore.dev>
In-Reply-To: <506354@nixpkgs.nixlore.dev>
References: <506354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506354#issuecomment-4236628521
X-GitHub-Login: cowburrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Workaround
> 
> ```
>   environment.systemPackages = with pkgs; [
>     #logseq
>     (logseq.override { electron = electron_39; })
>   ];
> ```

Just want to note that this does not work with either logseq 0.10.14 on nixpkgs or an older version of the nixpkgs flake.

I had downgraded my system back after logseq wasn't working to fix later, and tried adding this override and it didn't build properly.

but it works after a nix flake update.
