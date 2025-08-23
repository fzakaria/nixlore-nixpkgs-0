From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakaotalk: init at 25.7.3
Date: Sat, 23 Aug 2025 22:58:47 +0000
Message-ID: <436278.rc2296359654@nixpkgs.nixlore.dev>
In-Reply-To: <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
References: <436278@nixpkgs.nixlore.dev> <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436278#discussion_r2296359654
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakaotalk/package.nix b/pkgs/by-name/ka/kakaotalk/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    url = "https://app-pc.kakaocdn.net/talk/win32/KakaoTalk_Setup.exe";
> +    sha256 = "1ialyqgd1lsbg5cc8dzgww9k2ikb5nwrakjgk0176wr0jii9z2vk";
> +  };
> +
> +  icon = fetchurl {
> +    name = "kakaotalk.png";
> +    url = "https://t1.kakaocdn.net/kakaocorp/kakaocorp/admin/service/453a624d017900001.png";
> +    sha256 = "0ax8127r4szkr490n2rwxx94gms4g7kqx2zmhq8wwdy6bngcs56m";

same as above, we should use sri based hash
