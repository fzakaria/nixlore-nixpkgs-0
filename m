From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Joplin has Denial of Service (DoS) via Uncontrolled Resource Allocation through Title Input
Date: Sat, 23 May 2026 20:38:23 +0000
Message-ID: <522559.c4526472005@nixpkgs.nixlore.dev>
In-Reply-To: <522559@nixpkgs.nixlore.dev>
References: <522559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522559#issuecomment-4526472005
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems blown way out of proportion to me. If an attacker has access to a user's system and is able to exfiltrate the auth token, they surely could crash the application with or without this bug. Not to mention that a note taking app being crashed would be the least concern in that case – think data itself getting exfiltrated, or literally anything else. The http server also only listens on `::1`.
