From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] venator: init at 1.0.4
Date: Fri, 14 Nov 2025 18:43:54 +0000
Message-ID: <428403.c3534100148@nixpkgs.nixlore.dev>
In-Reply-To: <428403@nixpkgs.nixlore.dev>
References: <428403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428403#issuecomment-3534100148
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not totally sure about this, but I think this should better be fixed upstream. The minor versions differ in `Cargo.lock` and `package-lock.json` The build might has been created with an older tauri version that does not validate this constraint.
