From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: fix check with restricted listxattr
Date: Tue, 20 Oct 2026 19:26:09 +0000
Message-ID: <573977.c6299406414@nixpkgs.nixlore.dev>
In-Reply-To: <573977@nixpkgs.nixlore.dev>
References: <573977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573977#issuecomment-6299406414
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the fuse tests also have `mkcomposefs`. That explains the failure...
