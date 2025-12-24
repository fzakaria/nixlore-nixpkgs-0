From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cdk-cli: init at 2.1100.1
Date: Wed, 24 Dec 2025 00:14:01 +0000
Message-ID: <473650.c3688256917@nixpkgs.nixlore.dev>
In-Reply-To: <473650@nixpkgs.nixlore.dev>
References: <473650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473650#issuecomment-3688256917
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm game to maintain this. I'm wondering though why we are attempting to package this as a standalone derivation rather than inside the nodePackages umbrella? I've been under the impression that the node package stays relatively up to date.

nodePackages is deprecated(see the linked issue in the project this is part of) so we want to remove and repackage every available package in the set
