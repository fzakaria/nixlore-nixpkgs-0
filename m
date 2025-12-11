From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mlc:_3.9a_=E2=86=92_3.12?=
Date: Thu, 11 Dec 2025 20:00:08 +0000
Message-ID: <467387.c3643575166@nixpkgs.nixlore.dev>
In-Reply-To: <467387@nixpkgs.nixlore.dev>
References: <467387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467387#issuecomment-3643575166
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks mostly good now. I just a few suggestions:
1. Please rebase your branch as there are some merge conflicts because of 567e8dfd8eddc5468e6380fc563ab8a27422ab1d
2. Not sure if this is better but I'd squash some of these commits into one?
3. You could replace the meta = rec { with a set, like you did with the other one?
