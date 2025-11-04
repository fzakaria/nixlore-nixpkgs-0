From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Tue, 04 Nov 2025 20:00:37 +0000
Message-ID: <457622.rc2491895273@nixpkgs.nixlore.dev>
In-Reply-To: <457622.rc2483902370@nixpkgs.nixlore.dev>
References: <457622@nixpkgs.nixlore.dev> <457622.rc2483902370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457622#discussion_r2491895273
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pyusb
> +    shiboken6
> +  ];
> +
> +  pythonImportsCheck = [ "mtkclient" ];
> +
> +  # Note: No need to install mtkclient udev rules, 50-android.rules is covered by
> +  #       systemd 258 or newer and 51-edl.rules only applies to Qualcomm (i.e. not MTK).

Proposal: someone closes this MR; wait until 25.11 is released, and then your `mtkclient` MR should be included in that. What do you think?
