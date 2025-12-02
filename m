From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Tue, 02 Dec 2025 10:44:28 +0000
Message-ID: <464965.c3601384743@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3601384743
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main difference between webkitgtk 4.0 and 4.1 is the libsoup dependency. The former depends on the insecure 2.4 version and the latter on the maintained 3.x version. IIRC, we can't just replace libsoup as well, because other things depend on it as well (not sure anymore). I did try with 4.1, I believe, and was not able to make it work. I do think this requires upstream changes to work with 4.1.
