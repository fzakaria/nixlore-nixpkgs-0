From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stevia: init at 0.51.0
Date: Wed, 03 Dec 2025 01:55:50 +0000
Message-ID: <466897.c3604698500@nixpkgs.nixlore.dev>
In-Reply-To: <466897@nixpkgs.nixlore.dev>
References: <466897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466897#issuecomment-3604698500
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the xml schemas aren't being installed into $out/share/glib-2.0 like they should be, which leads to a crash, https://src.fedoraproject.org/rpms/stevia/blob/rawhide/f/stevia.spec#_87 looks like it contains some more info that could help packaging
