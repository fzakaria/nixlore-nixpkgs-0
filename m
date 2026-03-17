From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 7.00
Date: Tue, 17 Mar 2026 16:22:03 +0000
Message-ID: <500548.c4076253295@nixpkgs.nixlore.dev>
In-Reply-To: <500548@nixpkgs.nixlore.dev>
References: <500548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500548#issuecomment-4076253295
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out that I needed to specify the full path because the script uses `command -x` to check for existence which looks for the full path.
