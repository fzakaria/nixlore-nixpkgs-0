From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: 1.6.2 -> 1.6.4
Date: Wed, 17 Dec 2025 20:01:09 +0000
Message-ID: <471269.c3666948505@nixpkgs.nixlore.dev>
In-Reply-To: <471269@nixpkgs.nixlore.dev>
References: <471269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471269#issuecomment-3666948505
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application actually doesn't need vkbasalt, it just configures it. So just removing the check for it would work. The user would've to install vkbasalt manually for the configuration to be usable. Are there any good alternatives, or is this fine?
