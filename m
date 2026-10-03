From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buzz-relay: init at 0.1.0-unstable-2026-10-03, nixos/buzz-relay: init module
Date: Sat, 03 Oct 2026 01:06:58 +0000
Message-ID: <569154.c5963937454@nixpkgs.nixlore.dev>
In-Reply-To: <569154@nixpkgs.nixlore.dev>
References: <569154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569154#issuecomment-5963937454
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 🧪 Runtime Verification
Tested on `x86_64-linux` (NixOS):
- Deployed via the provided NixOS container module (`container@buzz`) with Typesense full-text indexing backend.
- Verified NIP-11 information endpoint (`http://10.85.46.131:3000/`), NIP-42 WebSocket authentication, channel subscriptions, and Blossom blob upload/download (`buzz upload file` / `buzz media get`).
- 0 failed systemd units.
