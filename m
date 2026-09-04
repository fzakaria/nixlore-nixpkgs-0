From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: velocity
Date: Fri, 04 Sep 2026 21:17:33 +0000
Message-ID: <559993.c5546553809@nixpkgs.nixlore.dev>
In-Reply-To: <559993@nixpkgs.nixlore.dev>
References: <559993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559993#issuecomment-5546553809
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand it correctly this was introduced by a gradle update in #557979 without updating the dependencies of velocity (as the PR was tested on aarch64-darwin which is not supported by the velocity package).
The issue should be fixed by #559703
