From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Mon, 28 Sep 2026 12:23:26 +0000
Message-ID: <567772.c5869758143@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772#issuecomment-5869758143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

continuwuty is a federated software, so it talks to other online services more or less, so we do not need to do the dance of having a latest package and can just upgrade it inplace, like it is done with matrix synapse. We can eat the breaking change here as anything else is unreasonable. No one wants or should stay at this old version anyhow.
