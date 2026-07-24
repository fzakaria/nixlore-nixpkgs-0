From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discoverability on which modular services are supported where
Date: Fri, 24 Jul 2026 11:21:28 +0000
Message-ID: <545204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545204
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modular services (#428084) expose info that facilitates running on (so far) e.g. Home Manager, finix, nimi, and NixOS - in the future potentially also including user services, see #524517.

a nix user looking to use given software on the platform of their choosing might thus wonder:

> is this service supported in the way I wanted to consume it?

answers could include:

- yes
- no (+ reason? which could maybe be inferred from our info on the service + consuming platform)
- untested

such a user might want to be able to find the answer to their question online.
right now, that would involve browsing source code, but given structured data, it should get easier to answer this, so that the answers could also be published thru say <https://search.nixos.org/>.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545204
