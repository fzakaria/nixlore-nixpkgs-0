From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Sat, 15 Nov 2025 14:21:20 +0000
Message-ID: <461327.c3536533182@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3536533182
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I mainly tried with trial and error, and with dynamic user, I have this issue: 
```
nov. 15 15:20:58 jonquille beszel-agent[403423]: 2025/11/15 15:20:58 WARN Error connecting to systemd err="read unix @->/run/dbus/system_bus_socket: recvmsg: connection reset by peer" ref=https://beszel.dev/guide/systemd
