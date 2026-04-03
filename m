From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3 -> 2026.1.1
Date: Fri, 03 Apr 2026 23:28:23 +0000
Message-ID: <506422.c4185600764@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422#issuecomment-4185600764
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should still not backport anything other than bugfixes and security fixes, since the release channels are supposed to be stable. 

You can pull in software from unstable if you want the latest releases of something. 

Also the plugins need to be updated since they are still on 25.11.

I would personally prefer to not bother backporting this, 26.05 will release next month anyway.
