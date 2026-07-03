From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add acmeS3BucketHost option to virtualHosts
Date: Fri, 03 Jul 2026 18:07:57 +0000
Message-ID: <536986.c4878521119@nixpkgs.nixlore.dev>
In-Reply-To: <536986@nixpkgs.nixlore.dev>
References: <536986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536986#issuecomment-4878521119
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the use-case for having an nginx plus this option?

I believe The S3 provider of Lego only do the upload part, it does not serve the bucket over http. The bucket content need to be served somehow under the domain of the requested cert at `/.well-known/acme-challenge`.
