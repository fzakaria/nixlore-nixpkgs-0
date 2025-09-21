From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `beets-minimal`
Date: Sun, 21 Sep 2025 13:44:10 +0000
Message-ID: <444652.c3316005052@nixpkgs.nixlore.dev>
In-Reply-To: <444652@nixpkgs.nixlore.dev>
References: <444652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444652#issuecomment-3316005052
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a little digging, the problem seems to come down to `disableAllPlugins` being set for `beets-minimal`. Perhaps some additional tests would need to be disabled?
