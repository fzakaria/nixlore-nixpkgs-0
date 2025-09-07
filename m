From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 5.0.6 -> 5.0.8
Date: Sun, 07 Sep 2025 13:21:32 +0000
Message-ID: <439841.c3263772784@nixpkgs.nixlore.dev>
In-Reply-To: <439841@nixpkgs.nixlore.dev>
References: <439841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439841#issuecomment-3263772784
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I know deleting env.{SOURCE_DATE_EPOCH,HOSTNAME} can be a seperate pr. but can you addup the change in this upgrade. As changing openmpi will cause massive rebuild, so i would like to commit this small change when upgrading openmpi.~~

Sorry, i was too lazy to open a new pr and add commit message. Now i decide to fix this in a seperate pr without polluting this thread.
