From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: Skip umlaut test that fails on ZFS
Date: Wed, 17 Sep 2025 23:43:23 +0000
Message-ID: <427579.c3304866353@nixpkgs.nixlore.dev>
In-Reply-To: <427579@nixpkgs.nixlore.dev>
References: <427579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427579#issuecomment-3304866353
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe a lot of guides have this because it is ideal for Samba/SMB shares, and suspect it was just copied blindly to the root filesystem by people who weren't necessarily aware of the implications. 

The reason it can be a big deal is because the property is read-only - you can't change it without recreating the dataset, or the entire zpool if it was created that way. Needless to say it can be a pain to essentially reinstall, especially if your only backup medium is a spinning hard drive over USB. 

I don't think I can weigh in very well on the implications myself; just supplying context for those who can
