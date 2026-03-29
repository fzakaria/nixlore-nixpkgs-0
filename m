From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 29 Mar 2026 12:13:20 +0000
Message-ID: <431820.c4150042200@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-4150042200
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with `1`, as it isn't a Windows convention, and retrofitting this will create complication and changes to nearly every single windows targeted package ever made, and maybe even the software itself.
However, other than that, I am quite on board. And ty for the clarification on why we must read the registry (though I wonder if this could be handled in the deployment process instead 🤔).
