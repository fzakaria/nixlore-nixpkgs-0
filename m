From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Tue, 29 Sep 2026 00:09:20 +0000
Message-ID: <553148.rc4128280274@nixpkgs.nixlore.dev>
In-Reply-To: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev> <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#discussion_r4128280274
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/update.py b/pkgs/by-name/wi/widevine-cdm/update.py
> @@ -0,0 +1,63 @@
> [...]
> +
> +def main() -> None:
> +    version = get_latest_version()
> +    print(f"Latest Google Chrome Version: {version}")
> +
> +    deb_urls = {
> +        "amd64": f"https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_{version}-1_amd64.deb",
> +        "arm64": f"https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_{version}-1_arm64.deb",

Replace `{version}` with `{googleChromeVersion}` in both above .deb download urls
