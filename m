From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maxima: 5.47.0 -> 5.49.0
Date: Sun, 21 Jun 2026 16:48:45 +0000
Message-ID: <533427.c4762641159@nixpkgs.nixlore.dev>
In-Reply-To: <533427@nixpkgs.nixlore.dev>
References: <533427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533427#issuecomment-4762641159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sage-tests> **********************************************************************
sage-tests> File "/nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/integration/external.py", line 33, in sage.symbolic.integration.external.maxima_integrator
sage-tests> Failed example:
sage-tests>     maxima_integrator(log(e^x*log(x)*sin(x))/x^2, x)
sage-tests> Exception raised:
sage-tests>     Traceback (most recent call last):
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 724, in _run
sage-tests>         self.compile_and_execute(example, compiler, test.globs)
sage-tests>         ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1148, in compile_and_execute
sage-tests>         exec(compiled, globs)
sage-tests>         ~~~~^^^^^^^^^^^^^^^^^
sage-tests>       File "<doctest sage.symbolic.integration.external.maxima_integrator[5]>", line 1, in <module>
sage-tests>         maxima_integrator(log(e**x*log(x)*sin(x))/x**Integer(2), x)
sage-tests>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/symbolic/integration/external.py", line 45, in maxima_integrator
sage-tests>         result = maxima.sr_integral(expression, v)
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/interfaces/maxima_lib.py", line 805, in sr_integral
sage-tests>         return max_to_sr(maxima_eval(([max_integrate],
sage-tests>                                       [sr_to_max(SR(a)) for a in args])))
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/interfaces/maxima_lib.py", line 1723, in max_to_sr
sage-tests>         args = [max_to_sr(a) for a in max_args]
sage-tests>                 ~~~~~~~~~^^^
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/interfaces/maxima_lib.py", line 1723, in max_to_sr
sage-tests>         args = [max_to_sr(a) for a in max_args]
sage-tests>                 ~~~~~~~~~^^^
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/interfaces/maxima_lib.py", line 1723, in max_to_sr
sage-tests>         args = [max_to_sr(a) for a in max_args]
sage-tests>                 ~~~~~~~~~^^^
sage-tests>       File "/nix/store/j8scadvnp34rig60d0pyhhbw1n521jfm-python3-3.13.13-env/lib/python3.13/site-packages/sage/interfaces/maxima_lib.py", line 1717, in max_to_sr
sage-tests>         raise RuntimeError("Encountered operator mismatch in maxima-to-sr translation")
sage-tests>     RuntimeError: Encountered operator mismatch in maxima-to-sr translation
sage-tests> **********************************************************************
sage-tests> 1 item had failures:
sage-tests>    1 of   7 in sage.symbolic.integration.external.maxima_integrator
sage-tests>     [14 tests, 1 failure, 1.47s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/pynac_constant_impl.pxi
sage-tests>     [18 tests, 0.02s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/maxima_wrapper.py
sage-tests>     [33 tests, 1.21s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/pynac_function_impl.pxi
sage-tests>     [18 tests, 0.02s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/random_tests.py
sage-tests>     [47 tests, 1.39s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/pynac.pxi
sage-tests>     [1 test, 0.59s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/ring.pyx
sage-tests>     [263 tests, 1.74s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/ring.pxd
sage-tests>     [0 tests, 0.00s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/series_impl.pxi
sage-tests>     [88 tests, 0.08s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/subring.py
sage-tests>     [177 tests, 0.09s wall]
sage-tests> ../nix/store/kia18lnbr8wr5kz5g79r5if95y96k8bb-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=302590764970392001862468097213218163351 /nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/integration/integral.py
sage-tests> **********************************************************************
sage-tests> File "/nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/integration/integral.py", line 575, in sage.symbolic.integration.integral.integrate
sage-tests> Failed example:
sage-tests>     integrate(1/x^3,x,-1,3)
sage-tests> Expected:
sage-tests>     Traceback (most recent call last):
sage-tests>     ...
sage-tests>     ValueError: Integral is divergent.
sage-tests> Got:
sage-tests>     NaN
sage-tests> **********************************************************************
sage-tests> File "/nix/store/ca961fl44wxpp608964vwrhgah0ifafh-sage-src-10.9/src/sage/symbolic/integration/integral.py", line 614, in sage.symbolic.integration.integral.integrate
sage-tests> Failed example:
sage-tests>     print(f.integral(x))
sage-tests> Expected:
sage-tests>     x*y^z + 1/16*sqrt(pi)*((I + 1)*sqrt(2)*erf((1/2*I + 1/2)*sqrt(2)*x)
sage-tests>                             + (I - 1)*sqrt(2)*erf((1/2*I - 1/2)*sqrt(2)*x)
sage-tests>                             - (I - 1)*sqrt(2)*erf(sqrt(-I)*x)
sage-tests>                             + (I + 1)*sqrt(2)*erf((-1)^(1/4)*x))
sage-tests> Got:
sage-tests>     x*y^z + 1/16*sqrt(pi)*((I + 1)*sqrt(2)*erf((1/2*I + 1/2)*sqrt(2)*x) - (I - 1)*sqrt(2)*erf(sqrt(-I)*x) - 2*sqrt(2)*imag_part(erf((-1)^(1/4)*x)) + 2*sqrt(2)*real_part(erf((-1)^(1/4)*x)))
```
