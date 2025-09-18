From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 20:10:15 +0000
Message-ID: <444094.c3309505591@nixpkgs.nixlore.dev>
In-Reply-To: <444094@nixpkgs.nixlore.dev>
References: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094#issuecomment-3309505591
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switch to old version desktop fix problem
at 2025.09.10 connection work good

some updates break the package

amnezia-vpn 4.8.10 version work success on nixos unstable 2025.09.10 but not today
```
$ AmneziaVPN
QSystemTrayIcon::setVisible: No Icon set
Updated website URL: "https://storage.googleapis.com/amnezia/amnezia.org"
IpcClient::init succeed
Started AmneziaVPN version 4.8.10.0
NixOS 25.11 (Xantusia) (x86_64)
SSL backend: OpenSSL 3.5.1 1 Jul 2025
VpnConfigurator::getDnsForConfig "1.1.1.1" "1.0.0.1"
"ConnectToVpn, Server index is 0, container is amnezia-awg, route mode is" Settings::VpnOnlyForwardSites
IpcClient::init succeed
[2025-09-18 20:12:53.027Z] [DEBUG] Amnezia LocalSocketController : Initializing
[2025-09-18 20:12:53.027Z] [DEBUG] Amnezia LocalSocketController : Connecting to: /var/run/amneziavpn/daemon.socket
[2025-09-18 20:12:53.027Z] [DEBUG] Amnezia LocalSocketController : Daemon connected
[2025-09-18 20:12:53.027Z] [DEBUG] Amnezia LocalSocketController : Check status
[2025-09-18 20:12:53.027Z] [DEBUG] Amnezia LocalSocketController : Reading
[2025-09-18 20:12:53.027Z] [DEBUG] Amnezia LocalSocketController : Parse command: status
[2025-09-18 20:12:53.270Z] [DEBUG] Amnezia LocalSocketController : Reading
[2025-09-18 20:12:53.270Z] [DEBUG] Amnezia LocalSocketController : Parse command: connected
[2025-09-18 20:12:53.270Z] [DEBUG] Amnezia LocalSocketController : Handshake completed with: UXRFSe
```
https://github.com/user-attachments/assets/4311f2ac-b533-4aae-a4ce-2d5f55deb541
