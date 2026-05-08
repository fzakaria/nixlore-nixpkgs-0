From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn-bin: init at 4.8.15.4
Date: Fri, 08 May 2026 19:02:01 +0000
Message-ID: <517679.rc3210755317@nixpkgs.nixlore.dev>
In-Reply-To: <517679.rc3210556407@nixpkgs.nixlore.dev>
References: <517679@nixpkgs.nixlore.dev> <517679.rc3210556407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517679#discussion_r3210755317
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn-bin/package.nix b/pkgs/by-name/am/amnezia-vpn-bin/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +      --set QML2_IMPORT_PATH "$out/share/amnezia-vpn/service/qml" \
> +      --set QT_PLUGIN_PATH "$out/share/amnezia-vpn/service/plugins" \
> +      --set QT_QPA_PLATFORM_PLUGIN_PATH "$out/share/amnezia-vpn/service/plugins/platforms" \
> +      --set QTDIR "$out/share/amnezia-vpn/service" \
> +      --set CQT_PKG_ROOT "$out/share/amnezia-vpn/service"
> +
> +    sed -i "s|ExecStart=/opt/AmneziaVPN/service/AmneziaVPN-service.sh|ExecStart=$out/bin/AmneziaVPN-service|g" $out/share/amnezia-vpn/AmneziaVPN.service
> +    sed -i '\|^Environment=LD_LIBRARY_PATH=/opt/AmneziaVPN/client/lib$|d' $out/share/amnezia-vpn/AmneziaVPN.service

Done
