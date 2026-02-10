From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tesserocr: drop superfluous patch
Date: Tue, 10 Feb 2026 17:10:28 +0000
Message-ID: <488827.c3879483944@nixpkgs.nixlore.dev>
In-Reply-To: <488827@nixpkgs.nixlore.dev>
References: <488827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488827#issuecomment-3879483944
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488827`
Commit: `6009202e2f0edb36c2d3df3ad032034f0dd1e565`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.tesserocr
- python313Packages.tesserocr.dist
- python314Packages.tesserocr
- python314Packages.tesserocr.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python313Packages.tesserocr
<pre>      |                                                   ~~~~~~~~~~~^
/nix/store/caa2islmjaq9h67vkgh2sza4jbjpvfss-leptonica-1.85.0/include/leptonica/imageio.h:241:12: note: forward declaration of ‘struct Box’
  241 |     struct Box        *mediabox;     /*!&lt; bounding region for all images      */
      |            ^~~
tesserocr/tesserocr.cpp:54787:18: warning: ‘PyObject* __pyx_convert__to_py_struct__Box(Box)’ defined but not used [-Wunused-function]
54787 | static PyObject* __pyx_convert__to_py_struct__Box(struct Box s) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:12494:18: warning: ‘PyObject* __pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_3genexpr(PyObject*, float*, int)’ defined but not used [-Wunused-function]
12494 | static PyObject *__pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_3genexpr(CYTHON_UNUSED PyObject *__pyx_self, float *__pyx_genexpr_arg_0, int __pyx_genexpr_arg_1) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:12388:18: warning: ‘PyObject* __pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_genexpr(PyObject*, float*, int)’ defined but not used [-Wunused-function]
12388 | static PyObject *__pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_genexpr(CYTHON_UNUSED PyObject *__pyx_self, float *__pyx_genexpr_arg_0, int __pyx_genexpr_arg_1) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:10324:18: warning: ‘PyObject* __pyx_pf_9tesserocr_9tesserocr_12pixa_to_list_genexpr(PyObject*, Pix**, int)’ defined but not used [-Wunused-function]
10324 | static PyObject *__pyx_pf_9tesserocr_9tesserocr_12pixa_to_list_genexpr(CYTHON_UNUSED PyObject *__pyx_self, struct Pix **__pyx_genexpr_arg_0, int __pyx_genexpr_arg_1) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:10231:18: warning: ‘PyObject* __pyx_f_9tesserocr_9tesserocr_boxa_to_list(Boxa*)’ defined but not used [-Wunused-function]
10231 | static PyObject *__pyx_f_9tesserocr_9tesserocr_boxa_to_list(struct Boxa *__pyx_v_boxa) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
error: command &#x27;/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/g++&#x27; failed with exit code 1</pre>

python314Packages.tesserocr
<pre>      |                                                   ~~~~~~~~~~~^
/nix/store/caa2islmjaq9h67vkgh2sza4jbjpvfss-leptonica-1.85.0/include/leptonica/imageio.h:241:12: note: forward declaration of ‘struct Box’
  241 |     struct Box        *mediabox;     /*!&lt; bounding region for all images      */
      |            ^~~
tesserocr/tesserocr.cpp:54795:18: warning: ‘PyObject* __pyx_convert__to_py_struct__Box(Box)’ defined but not used [-Wunused-function]
54795 | static PyObject* __pyx_convert__to_py_struct__Box(struct Box s) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:12494:18: warning: ‘PyObject* __pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_3genexpr(PyObject*, float*, int)’ defined but not used [-Wunused-function]
12494 | static PyObject *__pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_3genexpr(CYTHON_UNUSED PyObject *__pyx_self, float *__pyx_genexpr_arg_0, int __pyx_genexpr_arg_1) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:12388:18: warning: ‘PyObject* __pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_genexpr(PyObject*, float*, int)’ defined but not used [-Wunused-function]
12388 | static PyObject *__pyx_pf_9tesserocr_9tesserocr_14PyPageIterator_12BlockPolygon_genexpr(CYTHON_UNUSED PyObject *__pyx_self, float *__pyx_genexpr_arg_0, int __pyx_genexpr_arg_1) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:10324:18: warning: ‘PyObject* __pyx_pf_9tesserocr_9tesserocr_12pixa_to_list_genexpr(PyObject*, Pix**, int)’ defined but not used [-Wunused-function]
10324 | static PyObject *__pyx_pf_9tesserocr_9tesserocr_12pixa_to_list_genexpr(CYTHON_UNUSED PyObject *__pyx_self, struct Pix **__pyx_genexpr_arg_0, int __pyx_genexpr_arg_1) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tesserocr/tesserocr.cpp:10231:18: warning: ‘PyObject* __pyx_f_9tesserocr_9tesserocr_boxa_to_list(Boxa*)’ defined but not used [-Wunused-function]
10231 | static PyObject *__pyx_f_9tesserocr_9tesserocr_boxa_to_list(struct Boxa *__pyx_v_boxa) {
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
error: command &#x27;/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/g++&#x27; failed with exit code 1</pre>
