From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 13:18:48 +0000
Message-ID: <510468.c4260360094@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#issuecomment-4260360094
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vim-plugin-names` doesn't show in online diff, but that's something that would be nice having help vetting which plugins we want to stay on `HEAD` to prevent massive rollbacks... I tried scripting looking for commit deviation from release tags and bumping ones that stopped cutting releases. But, there are a lot of plugins.. not sure if anything got messed up in merge conflicts / checking
