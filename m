From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-08-30
Date: Mon, 01 Sep 2025 18:25:12 +0000
Message-ID: <435155.c3243061253@nixpkgs.nixlore.dev>
In-Reply-To: <435155@nixpkgs.nixlore.dev>
References: <435155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435155#issuecomment-3243061253
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`luaPackages.neotest` is still failing for me on x86_64-linux:
```console
Testing:        /build/source/tests/unit/client/strategies/integrated_spec.lua  
Success ||      integrated strategy produces output     
Success ||      integrated strategy returns exit code   
Success ||      integrated strategy stops the job       
Fail    ||      integrated strategy streams output      
            ...wf1-lua5.2-nvim-nio-1.10.1-1/share/lua/5.2/nio/tests.lua:48: Test task failed with message:
            The coroutine failed with this message: 
            ...ry.nvim-scm-1-unstable-scm-1/lua/luassert/assertions.lua:115: the 'equals' function requires a minimum of 2 arguments, got: 1
            stack traceback:
                [C]: in function 'error'
                ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:169: in function 'assert'
                ...ry.nvim-scm-1-unstable-scm-1/lua/luassert/assertions.lua:115: in function 'callback'
                ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:43: in function 'equal'
                .../source/tests/unit/client/strategies/integrated_spec.lua:58: in function <.../source/tests/unit/client/strategies/integrated_spec.lua:48>
            
            stack traceback:
                ...wf1-lua5.2-nvim-nio-1.10.1-1/share/lua/5.2/nio/tests.lua:48: in function <...wf1-lua5.2-nvim-nio-1.10.1-1/share/lua/5.2/nio/tests.lua:31>
                
Success ||      integrated strategy opens attach window 
        
Success:        4       
Failed :        1       
Errors :        0       
```
Edit: after running it a few more times it passed
