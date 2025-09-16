From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.110 -> 1.11.111
Date: Tue, 16 Sep 2025 21:30:35 +0000
Message-ID: <441754.c3300416129@nixpkgs.nixlore.dev>
In-Reply-To: <441754@nixpkgs.nixlore.dev>
References: <441754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441754#issuecomment-3300416129
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@transcaffeine this broke the icon referenced in the desktop file, so probably also in all task bars, menus, etc.

Upstream removed the different sized variants from their git repo, now relying on `electron-builder` to generate these from one file. We don't use `electron-builder` here however (which I assume will probably cause more breakage like this down the line)
