From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redmine: symlink /run/redmine dirs in preStart
Date: Sun, 25 Jan 2026 23:18:08 +0000
Message-ID: <483102.c3797388087@nixpkgs.nixlore.dev>
In-Reply-To: <483102@nixpkgs.nixlore.dev>
References: <483102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483102#issuecomment-3797388087
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glancing at the test, it looks like a very simple smoke test that ought to work on any arch. If the service can't start in this test, I don't think it can start on a real system either.
