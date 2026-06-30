From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add acmeS3BucketHost option to virtualHosts
Date: Tue, 30 Jun 2026 15:10:50 +0000
Message-ID: <536986.c4845060564@nixpkgs.nixlore.dev>
In-Reply-To: <536986@nixpkgs.nixlore.dev>
References: <536986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536986#issuecomment-4845060564
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I couldn't find a way to implement this with existing options. Could you point me to how you'd do this?

edit: yeah, I guess I can do it by not using `useACMEHost` or `enableACME` and setting up ssl certificate paths and `reloadServices` manually...
