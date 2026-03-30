From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Mon, 30 Mar 2026 13:20:02 +0000
Message-ID: <500431.c4154996115@nixpkgs.nixlore.dev>
In-Reply-To: <500431@nixpkgs.nixlore.dev>
References: <500431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500431#issuecomment-4154996115
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If/Whenever this gets removed as a global package, there always is the possibility for special treatment and using a in file local only package. This approach is often used to package weird one off libraries needed to run the software. An example that comes to mind is the still unmerged baballonia PR. It uses a weird one of flavor of OpenCV and has a C# wrapper, those things are not packaged as their own thing, but just within the baballonia package. 

I know this is not very nice or clean or whatever, but at the end of the day, the only real priority should be to make a package functional. And in its current state it simply isnt. Im also not a fan about refusing to fix something right now, because in the vague future it will cause an issue. The package is still there, the progress of removing this has stalled, and even if it gets removed a one of within the package.nix library is still an option, just like a the weird opencv flavor is.
