From: "dmitriiStepanidenko" <dmitriiStepanidenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: location.{latitude/longitude} should support file version
Date: Fri, 24 Oct 2025 01:49:45 +0000
Message-ID: <455037.c3440367841@nixpkgs.nixlore.dev>
In-Reply-To: <455037@nixpkgs.nixlore.dev>
References: <455037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455037#issuecomment-3440367841
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant partially. For example, I wrote a template for redshift, but it would return an error if location.{latitude/longitude} was undefined, so I assigned some dummy value for location.{latitude/longitude} and then redshift works with my template. But I still think that secret files would be a better solution
