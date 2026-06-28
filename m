From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wget on zfs
Date: Sun, 28 Jun 2026 02:31:16 +0000
Message-ID: <488504.c4824244026@nixpkgs.nixlore.dev>
In-Reply-To: <488504@nixpkgs.nixlore.dev>
References: <488504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488504#issuecomment-4824244026
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to reproduce this on current master ([e6a1b1f](https://github.com/NixOS/nixpkgs/commit/e6a1b1f7541f41da374af7909a0f5eca3dcb5e04)). From inspecting the build log, it seems that at least some of the relevant failures are related to filesystem path normalization, specifically since I am running on zfs. Logs attached. [log.txt](https://github.com/user-attachments/files/29420450/log.txt)

I am also running on zfs
