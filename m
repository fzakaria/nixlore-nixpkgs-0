From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 19:45:02 +0000
Message-ID: <444094.c3309380374@nixpkgs.nixlore.dev>
In-Reply-To: <444094@nixpkgs.nixlore.dev>
References: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094#issuecomment-3309380374
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something like this (most important)

```
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "LinuxFirewall" "LinuxFirewall::uninstall() complete"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Read Data"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Command received: deactivate"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Connection released"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServer" "New connection received"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Connection created"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Read Data"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Command received: status"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "Daemon" "Status request"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Read Data"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Command received: activate"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "Daemon" "Activating interface"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "WireguardUtilsLinux" "Created wireguard interface amn0"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "LinuxRouteMonitor" "LinuxRouteMonitor created."
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "WireguardGo" "ERROR: (amn0) 2025/09/19 00:43:11 IPC error -22: invalid UAPI device key: j1"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "WireguardGo" "ERROR: (amn0) 2025/09/19 00:43:11 IPC error -22: invalid UAPI device key: j1"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "WireguardUtilsLinux" "Interface configuration failed: Unknown error -22"
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "Daemon" "Interface creation failed."
сен 19 00:43:11 desktop AmneziaVPN-service[10228]: Amnezia "DaemonLocalServerConnection" "Failed to activate the interface"
```

hide many lines about separate tuneling

thx
