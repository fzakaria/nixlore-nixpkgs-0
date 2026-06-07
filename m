From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdrive: init at 3.8.1.4
Date: Sun, 07 Jun 2026 11:25:42 +0000
Message-ID: <483592.c4642356104@nixpkgs.nixlore.dev>
In-Reply-To: <483592@nixpkgs.nixlore.dev>
References: <483592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483592#issuecomment-4642356104
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JalilArfaoui I think nixpkgs would be better off building kDrive from source rather than using the appimage artifact.

I did put a great deal of effort packaging it from source in the past, with more or less success and a few bugs though. But it seems the latest version (3.8.5) is building fine now and works, as reported by @FelixLusseau.

I suggest that we somehow sync to push a kDrive version built from sources to nixpkgs. I just have to find some time to look (again) further into it.
