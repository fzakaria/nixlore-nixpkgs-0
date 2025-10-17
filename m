From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] cargo-tauri: 2.7.1 -> 2.8.4
Date: Fri, 17 Oct 2025 07:41:26 +0000
Message-ID: <452460.c3414256086@nixpkgs.nixlore.dev>
In-Reply-To: <452460@nixpkgs.nixlore.dev>
References: <452460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452460#issuecomment-3414256086
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually just remembered: this can't be backported, else people (including users of this in Nixpkgs!) will end up with the same build failures as https://github.com/NixOS/nixpkgs/pull/439100. Oops!
