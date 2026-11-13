From: "stephsi" <stephsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: 0.18.1 -> 0.21.0
Date: Fri, 13 Nov 2026 14:40:18 +0000
Message-ID: <576267.c6856151421@nixpkgs.nixlore.dev>
In-Reply-To: <576267@nixpkgs.nixlore.dev>
References: <576267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576267#issuecomment-6856151421
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 
unfortunately new version updates for ketch regularly cause build errors for aarch64-darwin.
Other contributions and myself fixed some of them, but as I do not have the time and no mac, I opened a new PR #587708, that sets badplatform for aarch64-darwin.
