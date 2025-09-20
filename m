From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pinocchio: 3.7.0 -> 3.8.0
Date: Sat, 20 Sep 2025 19:42:58 +0000
Message-ID: <444035.c3315197207@nixpkgs.nixlore.dev>
In-Reply-To: <444035@nixpkgs.nixlore.dev>
References: <444035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444035#issuecomment-3315197207
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
crocoddyl> ======================================================================                                                                                                                                    
crocoddyl> ERROR: test_try_step (__main__.TalosArmFDDPTest.test_try_step)                                                                                                                                            
crocoddyl> ----------------------------------------------------------------------                                                                                                                                    
crocoddyl> Traceback (most recent call last):                                                                                                                                                                        
crocoddyl>   File "/build/source/unittest/bindings/test_solvers.py", line 85, in test_try_step                                                                                                                       
crocoddyl>     self.solver_der.computeDirection()                                                                                                                                                                    
crocoddyl>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^                                                                                                                                                                    
crocoddyl>   File "/build/source/unittest/bindings/factory.py", line 2010, in computeDirection                                                                                                                       
crocoddyl>     self.calcDiff()                                                                                                                                                                                       
crocoddyl>     ~~~~~~~~~~~~~^^                                                                                                                                                                                       
crocoddyl>   File "/build/source/unittest/bindings/factory.py", line 2053, in calcDiff         
crocoddyl>     zip(self.problem.runningModels, self.problem.runningDatas, self.xs[1:])         
crocoddyl>                                                                ~~~~~~~^^^^          
crocoddyl> TypeError: Invalid index type
```

I'll have a look later
