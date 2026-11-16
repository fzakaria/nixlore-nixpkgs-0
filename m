From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Mon, 16 Nov 2026 13:32:20 +0000
Message-ID: <576413.c6917879253@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#issuecomment-6917879253
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `ce7fbde3` per the protocol. DEVICE: NixOS VM with this PR's nordvpn files on nixpkgs-unstable `5d2b81a7`. PEER: another laptop running nordvpn 6.0.2, and an iPhone for routing.

- [x] 1–6 Setup
- [x] 7–9 Incoming
- [x] 10–14 Fileshare (step 10: the send just waits instead of erroring; the request never reaches DEVICE)
- [x] 15–20 Routing, iPhone as PEER (DEVICE isn't offered while routing is denied; after allowing, the iPhone's IP matches DEVICE's)
- [ ] 21–23 Local network, skipped: the VM has no real LAN
- [x] 24 SSH, tested PEER → DEVICE instead
- [x] 25 OpenVPN TCP/UDP and NordLynx via CLI
- [x] 26 GUI
