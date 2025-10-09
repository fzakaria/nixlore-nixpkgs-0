From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option with recent fontconfig versions
Date: Thu, 09 Oct 2025 21:56:34 +0000
Message-ID: <449715.c3387603875@nixpkgs.nixlore.dev>
In-Reply-To: <449715@nixpkgs.nixlore.dev>
References: <449715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449715#issuecomment-3387603875
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i do see them on my desktop PC, which I have not updated since monday
> 
> ```
> soveu@gaming /n/store> find . -name '70-no-bitmaps-except-emoji.conf'
> ./5kwqwv0l273i2c21x834friv4pwj5q5z-fontconfig-2.16.0/share/fontconfig/conf.avail/70-no-bitmaps-except-emoji.conf
> ./94migj77lfkqxjz8dzdicb68hgdiv53g-fontconfig-2.16.2/share/fontconfig/conf.avail/70-no-bitmaps-except-emoji.conf
> ./lscizzvxksjpvqd0kjkd04q264qq22yr-fontconfig-2.16.2/share/fontconfig/conf.avail/70-no-bitmaps-except-emoji.conf
> ```

Is it present in /etc/fonts/conf.d? I don't think they get symlinked there in older revisions of nixpkgs.
