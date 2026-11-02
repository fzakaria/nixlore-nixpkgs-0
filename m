From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lidarr: 3.1.0.4875 -> 3.1.6.5079, clean up, add connor-grady as maintainer
Date: Mon, 02 Nov 2026 14:08:42 +0000
Message-ID: <581035.rc4443356906@nixpkgs.nixlore.dev>
In-Reply-To: <581035.patch.37647911092a@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev> <581035.patch.37647911092a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035#discussion_r4443356906
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
> @@ -116,10 +106,9 @@ buildDotnetModule {
> [...]
>      "FullyQualifiedName!~NzbDrone.Core.Test.MetadataSource.SkyHook.SkyHookProxySearchFixture"
> -  ]
> -  ++ lib.optionals stdenvNoCC.buildPlatform.isDarwin [
> -    # fails on macOS
> -    "FullyQualifiedName!~NzbDrone.Core.Test.Http.HttpProxySettingsProviderFixture"
> +
> +    "FullyQualifiedName!~NzbDrone.Core.Test.ParserTests.FingerprintingServiceFixture.should_fingerprint_file"
> +    "FullyQualifiedName!~NzbDrone.Core.Test.ParserTests.FingerprintingServiceFixture.should_lookup_file"

nit: do we want a comment for why these are skipped? ditto for disabledTests
