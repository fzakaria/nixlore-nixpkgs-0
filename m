From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] exiv2: 0.28.8 -> 0.28.9
Date: Wed, 02 Sep 2026 10:46:41 +0000
Message-ID: <558743.c5508351686@nixpkgs.nixlore.dev>
In-Reply-To: <558743@nixpkgs.nixlore.dev>
References: <558743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558743#issuecomment-5508351686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be fixed by this step: python3Packages.exiv2: 0.19.0 -> 0.19.2
(currently we have 0.18.1)  If we do so, it would be picking aac394ced05ac191ac1f360479781c734bdc9fff b8325a97c308a38418d56d6fd1674436218a1be3

The changelog does look suitable for picking: https://github.com/jim-easterbrook/python-exiv2/blob/0.19.2/CHANGELOG.txt
