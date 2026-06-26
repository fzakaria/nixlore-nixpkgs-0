From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs.service gets restarted when changed
Date: Fri, 26 Jun 2026 02:00:53 +0000
Message-ID: <535449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535449
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs is about as stateful as a desktop session and should *not* be restarted when changed. This started occurring with 26.05 I think? I have not debugged this yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535449
