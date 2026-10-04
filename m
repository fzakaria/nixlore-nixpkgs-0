From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reaper-sws-extension : build failure on current unstable
Date: Sun, 04 Oct 2026 10:03:48 +0000
Message-ID: <570106.c5978819496@nixpkgs.nixlore.dev>
In-Reply-To: <570106@nixpkgs.nixlore.dev>
References: <570106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570106#issuecomment-5978819496
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost certainly due to recent gcc updates, I believe I can just pull in a newer commit to fix it, upstream has https://github.com/reaper-oss/sws/commit/1eac4cba4d3f6f845c82689949f9afdfb5f35d25 on master
