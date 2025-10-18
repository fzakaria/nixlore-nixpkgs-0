From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sat, 18 Oct 2025 11:23:18 +0000
Message-ID: <453185.c3418275850@nixpkgs.nixlore.dev>
In-Reply-To: <453185@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#issuecomment-3418275850
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This PR extends genJqSecretsReplacementScript in a fully backwards compatible way
> 
> I don't think that's a requirement since we can update all uses within this PR. So feel free to require the use of LoadCredential if you think that simplifies the PR.

Done, looks a lot simpler now that everything is in the same utility function.
