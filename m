From: "RemcoSchrijver" <RemcoSchrijver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Sun, 30 Nov 2025 20:23:01 +0000
Message-ID: <466331.c3593292925@nixpkgs.nixlore.dev>
In-Reply-To: <466331@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#issuecomment-3593292925
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we split some of this up? 
For example depracting could be separate, that won't be a functional change so we can merge that in.

Also I know that the update script is all or nothing but maybe it's easier to seperate out the oss change-over and the business as usual updates? Seeing as the new builds for IDEA/PyCharm are a bit problematic?
