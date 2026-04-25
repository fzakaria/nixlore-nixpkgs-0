From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 20:59:38 +0000
Message-ID: <480196.rc3142561611@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142561611
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cisco-packet-tracer_8/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_8/package.nix
> @@ -194,9 +194,7 @@ stdenvNoCC.mkDerivation {
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      knownVulnerabilities = [
>        ''
> -        Cisco Packet Tracer 8 ships with qt5 qtwebengine.
> -
> -        ${lib.head libsForQt5.qtwebengine.meta.knownVulnerabilities}
> +        Cisco Packet Tracer 8 ships with qt5 qtwebengine, which has been removed due to being unmaintained and full of vulnerabilies.

We have `cisco-packet-tracer_9`. Perhaps let’s just drop this old version to avoid keeping a vendored version around?
