From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart_1_0: init at 1.0.0
Date: Tue, 27 Oct 2026 22:24:55 +0000
Message-ID: <579380.c6455105913@nixpkgs.nixlore.dev>
In-Reply-To: <579380@nixpkgs.nixlore.dev>
References: <579380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579380#issuecomment-6455105913
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is more or less identical to stalwart 0.16, I noticed that this part is missing for the webui?
> 
> ```diff
> -  doCheck = true;
> -  checkPhase = ''
> -    runHook preCheck
> -    npm run test
> -    runHook postCheck
> -  '';
> ```

The tests for that project have been removed from upstream [1]. So there's nothing to test with that version.

[1] https://stalw.art/blog/protecting-stalwart/
