From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.16.6 -> 1.20.4
Date: Fri, 10 Apr 2026 20:07:32 +0000
Message-ID: <508497.c4226458746@nixpkgs.nixlore.dev>
In-Reply-To: <508497@nixpkgs.nixlore.dev>
References: <508497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508497#issuecomment-4226458746
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `PYTHONPATH` to the wrappers. For some reason, the built binary (outside of nixpkgs-review or a shell environment) is having trouble finding modules when it didn't before. Don't really know why.
