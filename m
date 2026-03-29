From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: build fails with enableExperimental = true; missing librice dependency
Date: Sun, 29 Mar 2026 11:00:39 +0000
Message-ID: <504443.c4149910270@nixpkgs.nixlore.dev>
In-Reply-To: <504443@nixpkgs.nixlore.dev>
References: <504443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504443#issuecomment-4149910270
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing some grepping on `rice_turn_config_ref` I think we need to pin librice to 0.3.0.
