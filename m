From: "DoctorDalek1963" <DoctorDalek1963@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.7.1 -> 0.8.0
Date: Mon, 01 Sep 2025 21:48:08 +0000
Message-ID: <439320.c3243296453@nixpkgs.nixlore.dev>
In-Reply-To: <439320@nixpkgs.nixlore.dev>
References: <439320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439320#issuecomment-3243296453
X-GitHub-Login: DoctorDalek1963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying the file into the package output won't do anything by itself, but it makes it easier to integrate sunsetr into a module since the script is already there and you don't need a completely separate derivation with the same source. If someone wants to make a NixOS or home-manager module for sunsetr in future, this script will be easy to symlink into the right place on the system.
