From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.image: 2.18.1 -> 2.18.2
Date: Mon, 23 Feb 2026 02:30:25 +0000
Message-ID: <491992.r3838854232@nixpkgs.nixlore.dev>
In-Reply-To: <491992@nixpkgs.nixlore.dev>
References: <491992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491992#pullrequestreview-3838854232
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Testing functions in package 'image':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ..share/octave/octave_packages/image-2.18.2/@imref2d/contains.m  pass   10/10   [ 0.033s /  0.033s]
  ../share/octave/octave_packages/image-2.18.2/@imref2d/imref2d.m  pass   32/32   [ 0.132s /  0.132s]
  ..tave/octave_packages/image-2.18.2/@imref2d/intrinsicToWorld.m  pass    9/9    [ 0.020s /  0.020s]
  ..are/octave/octave_packages/image-2.18.2/@imref2d/sizesMatch.m  pass    6/6    [ 0.019s /  0.019s]
  ..tave/octave_packages/image-2.18.2/@imref2d/worldToIntrinsic.m  pass    7/7    [ 0.014s /  0.014s]
  ..tave/octave_packages/image-2.18.2/@imref2d/worldToSubscript.m  pass    7/7    [ 0.014s /  0.014s]
  ..share/octave/octave_packages/image-2.18.2/@imref3d/contains.m  pass   11/11   [ 0.025s /  0.025s]
  ../share/octave/octave_packages/image-2.18.2/@imref3d/imref3d.m  pass   37/37   [ 0.157s /  0.157s]
  ..tave/octave_packages/image-2.18.2/@imref3d/intrinsicToWorld.m  pass   13/13   [ 0.035s /  0.035s]
  ..tave/octave_packages/image-2.18.2/@imref3d/worldToIntrinsic.m  pass   10/10   [ 0.024s /  0.024s]
  ..tave/octave_packages/image-2.18.2/@imref3d/worldToSubscript.m  pass   11/11   [ 0.027s /  0.026s]
  ..-env/share/octave/octave_packages/image-2.18.2/@strel/strel.m  pass   28/28   [ 0.131s /  0.131s]
  ..18.2/x86_64-pc-linux-gnu-api-v60/__spatial_filtering__.cc-tst  pass   18/18   [ 0.037s /  0.037s]
  ..es/image-2.18.2/x86_64-pc-linux-gnu-api-v60/bwconncomp.cc-tst  pass   11/11   [ 0.060s /  0.060s]
  ..ckages/image-2.18.2/x86_64-pc-linux-gnu-api-v60/bwdist.cc-tst  pass   11/13   [ 0.056s /  0.056s]
                                                (expected failure) XFAIL   2
  ..ckages/image-2.18.2/x86_64-pc-linux-gnu-api-v60/bwfill.cc-tst  pass   10/10   [ 0.030s /  0.030s]
  ..ages/image-2.18.2/x86_64-pc-linux-gnu-api-v60/bwlabeln.cc-tst  pass   23/23   [ 0.072s /  0.072s]
  ..kages/image-2.18.2/x86_64-pc-linux-gnu-api-v60/conndef.cc-tst  pass   42/42   [ 0.054s /  0.054s]
  ..ge-2.18.2/x86_64-pc-linux-gnu-api-v60/graycomatrix_old.cc-tst  pass    2/2    [ 0.005s /  0.005s]
  ..es/image-2.18.2/x86_64-pc-linux-gnu-api-v60/hough_line.cc-tst  pass    1/1    [ 0.005s /  0.005s]
  ..kages/image-2.18.2/x86_64-pc-linux-gnu-api-v60/imerode.cc-tst  pass   19/19   [ 1.925s /  1.925s]
  ..image-2.18.2/x86_64-pc-linux-gnu-api-v60/imreconstruct.cc-tst  pass    9/9    [19.363s / 19.366s]
  ..ckages/image-2.18.2/x86_64-pc-linux-gnu-api-v60/intlut.cc-tst  pass   13/13   [ 0.016s /  0.016s]
  ..ges/image-2.18.2/x86_64-pc-linux-gnu-api-v60/watershed.cc-tst  pass    7/9    [ 0.047s /  0.047s]
                                                (expected failure) XFAIL   2
  ..0-env/share/octave/octave_packages/image-2.18.2/adaptthresh.m  pass   13/13   [ 0.098s /  0.098s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/affine2d.m  pass   18/18   [ 0.043s /  0.047s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/affine3d.m  pass    8/8    [ 0.030s /  0.030s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/applylut.m  pass    3/3    [ 0.026s /  0.026s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/axes2pix.m  pass   21/21   [ 0.037s /  0.037s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/bestblk.m  pass   12/12   [ 0.022s /  0.022s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/blockproc.m  pass   13/13   [ 0.037s /  0.037s]
  ...0-env/share/octave/octave_packages/image-2.18.2/bwareafilt.m  pass    8/8    [ 0.067s /  0.067s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/bweuler.m  pass    3/3    [ 0.011s /  0.011s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/bwhitmiss.m  pass    1/1    [ 0.007s /  0.007s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/bwmorph.m  pass   20/22   [ 0.132s /  0.132s]
                                                (expected failure) XFAIL   2
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/bwpack.m  pass   12/12   [ 0.015s /  0.015s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/bwperim.m  pass    9/9    [ 0.048s /  0.048s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/bwselect.m  pass    5/5    [ 0.026s /  0.026s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/bwunpack.m  pass   15/15   [ 0.026s /  0.026s]
  ..-env/share/octave/octave_packages/image-2.18.2/checkerboard.m  pass   14/14   [ 0.065s /  0.065s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/col2im.m  pass   15/15   [ 0.041s /  0.041s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/colfilt.m  pass    1/1    [ 0.006s /  0.006s]
  ...0-env/share/octave/octave_packages/image-2.18.2/colorangle.m  pass   20/21   [ 0.054s /  0.054s]
                                                (expected failure) XFAIL   1
  ...3.0-env/share/octave/octave_packages/image-2.18.2/cp2tform.m  pass    7/7    [175.486s /  1.667s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/deconvwnr.m  pass   27/27   [ 0.110s /  0.105s]
  ..e-10.3.0-env/share/octave/octave_packages/image-2.18.2/edge.m  pass   22/24   [ 0.342s /  0.342s]
                                                (expected failure) XFAIL   2
  ..3.0-env/share/octave/octave_packages/image-2.18.2/edgetaper.m  pass    2/2    [ 0.013s /  0.012s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/entropy.m  pass   10/10   [ 0.053s /  0.053s]
  ..0-env/share/octave/octave_packages/image-2.18.2/entropyfilt.m  pass    3/3    [ 0.039s /  0.039s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/fftconv2.m  pass    2/2    [ 0.047s /  0.046s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/fftconvn.m  pass   11/11   [ 5.250s /  3.240s]
  ...0-env/share/octave/octave_packages/image-2.18.2/findbounds.m  pass    1/1    [ 0.008s /  0.008s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/fspecial.m  pass   16/16   [ 1.693s /  1.693s]
  ..share/octave/octave_packages/image-2.18.2/getrangefromclass.m  pass    7/7    [ 0.015s /  0.015s]
  ..-env/share/octave/octave_packages/image-2.18.2/graycomatrix.m graycomatrix has been re-written. If you want to use the previous version, please run graycomatrix_old
 pass   36/36   [ 0.305s /  0.305s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/grayslice.m  pass   22/23   [ 0.139s /  0.138s]
                                                (expected failure) XFAIL   1
  ...0-env/share/octave/octave_packages/image-2.18.2/graythresh.m  pass   12/12   [ 0.453s /  0.453s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/histeq.m  pass    7/22   [ 0.099s /  0.099s]
                                                (expected failure) XFAIL  15
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/hough.m  pass   18/18   [ 0.096s /  0.096s]
  ...0-env/share/octave/octave_packages/image-2.18.2/houghlines.m  pass   34/34   [ 0.143s /  0.143s]
  ...0-env/share/octave/octave_packages/image-2.18.2/houghpeaks.m  pass   34/34   [ 0.176s /  0.176s]
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/im2bw.m  pass   14/14   [ 0.047s /  0.047s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/im2col.m  pass   28/28   [ 0.063s /  0.063s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/im2int16.m  pass    9/9    [ 0.011s /  0.011s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/im2single.m  pass   12/12   [ 0.023s /  0.023s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/im2uint16.m  pass   16/16   [ 0.019s /  0.019s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/im2uint8.m  pass   19/19   [ 0.022s /  0.022s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/imabsdiff.m  pass    6/6    [ 0.011s /  0.011s]
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/imadd.m  pass    6/6    [ 0.011s /  0.011s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imadjust.m  pass   36/36   [ 0.268s /  0.268s]
  ..env/share/octave/octave_packages/image-2.18.2/imapplymatrix.m  pass   39/39   [ 0.073s /  0.073s]
  ..-env/share/octave/octave_packages/image-2.18.2/imattributes.m  pass    4/5    [ 0.543s /  0.593s]
                                                (expected failure) XFAIL   1
  ..0-env/share/octave/octave_packages/image-2.18.2/imbilatfilt.m  pass   37/37   [ 0.120s /  0.120s]
  ...0-env/share/octave/octave_packages/image-2.18.2/imbinarize.m  pass   19/19   [ 0.091s /  0.091s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imbothat.m  pass    8/8    [ 0.027s /  0.027s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/imboxfilt.m  pass   84/84   [ 0.166s /  0.166s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imcast.m  pass   10/10   [ 0.028s /  0.028s]
  ..env/share/octave/octave_packages/image-2.18.2/imclearborder.m  pass    2/2    [ 0.018s /  0.018s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/imclose.m  pass    5/5    [ 0.017s /  0.017s]
  ..-env/share/octave/octave_packages/image-2.18.2/imcomplement.m  pass   14/14   [ 0.020s /  0.020s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imcrop.m  pass    9/9    [ 0.060s /  0.060s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imdivide.m  pass    6/6    [ 0.010s /  0.010s]
  ..env/share/octave/octave_packages/image-2.18.2/imextendedmax.m  pass   21/21   [ 0.047s /  0.047s]
  ..env/share/octave/octave_packages/image-2.18.2/imextendedmin.m  pass   21/21   [ 0.048s /  0.048s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imfill.m  pass   21/21   [ 0.110s /  0.110s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imfilter.m  pass    3/3    [ 0.031s /  0.031s]
  ..env/share/octave/octave_packages/image-2.18.2/imfindcircles.m  pass   39/39   [ 0.548s /  0.548s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imfuse.m  pass   51/53   [ 0.226s /  0.226s]
                                                (expected failure) XFAIL   2
  ..0-env/share/octave/octave_packages/image-2.18.2/imgaussfilt.m  pass   65/65   [ 0.132s /  0.132s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/imgetfile.m  pass    1/1    [ 0.003s /  0.003s]
  ...0-env/share/octave/octave_packages/image-2.18.2/imgradient.m  pass    1/1    [ 0.015s /  0.015s]
  ..-env/share/octave/octave_packages/image-2.18.2/imgradientxy.m  pass    1/1    [ 0.023s /  0.023s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imhist.m  pass    5/5    [ 0.023s /  0.023s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imhmax.m  pass   21/21   [ 0.042s /  0.042s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imhmin.m  pass   21/21   [ 0.042s /  0.042s]
  ..0-env/share/octave/octave_packages/image-2.18.2/imimposemin.m  pass   22/22   [ 0.040s /  0.040s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/imlincomb.m  pass    5/5    [ 0.009s /  0.009s]
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/immse.m  pass    6/6    [ 0.015s /  0.015s]
  ...0-env/share/octave/octave_packages/image-2.18.2/immultiply.m  pass    5/5    [ 0.009s /  0.009s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/imnoise.m  pass    7/7    [ 0.032s /  0.032s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imopen.m  pass    5/5    [ 0.018s /  0.018s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/impixel.m  pass    9/9    [ 0.034s /  0.034s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/impyramid.m  pass    1/4    [ 0.079s /  0.079s]
                                                (expected failure) XFAIL   3
  ...0-env/share/octave/octave_packages/image-2.18.2/imquantize.m  pass    8/8    [ 0.034s /  0.034s]
  ..env/share/octave/octave_packages/image-2.18.2/imregionalmax.m  pass    2/2    [ 0.012s /  0.012s]
  ..env/share/octave/octave_packages/image-2.18.2/imregionalmin.m  pass    3/3    [ 0.026s /  0.026s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/imremap.m  pass    1/1    [ 0.026s /  0.026s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imresize.m  pass   17/17   [ 0.607s /  0.607s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imrotate.m  pass    5/6    [ 4.338s /  0.439s]
                                                (expected failure) XFAIL   1
  ..3.0-env/share/octave/octave_packages/image-2.18.2/imsharpen.m  pass   18/20   [ 0.085s /  0.085s]
                                                (expected failure) XFAIL   2
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/imshear.m  pass   17/17   [ 0.025s /  0.025s]
  ...0-env/share/octave/octave_packages/image-2.18.2/imshowpair.m  pass   10/11   [ 0.035s /  0.142s]
                                                                   FAIL    1
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imsmooth.m  pass    1/1    [ 0.850s /  0.850s]
  ...0-env/share/octave/octave_packages/image-2.18.2/imsubtract.m  pass    8/8    [ 0.015s /  0.015s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imtophat.m  pass    8/8    [ 0.028s /  0.028s]
  ..0-env/share/octave/octave_packages/image-2.18.2/imtransform.m  pass   12/12   [ 7.712s /  0.417s]
  ..0-env/share/octave/octave_packages/image-2.18.2/imtranslate.m  pass    1/1    [ 0.009s /  0.011s]
  ...0-env/share/octave/octave_packages/image-2.18.2/insertText.m  pass   19/19   [ 0.164s /  0.164s]
  ..env/share/octave/octave_packages/image-2.18.2/integralImage.m  pass   10/10   [ 0.028s /  0.028s]
  ..nv/share/octave/octave_packages/image-2.18.2/integralImage3.m  pass   13/13   [ 0.029s /  0.029s]
  ..0-env/share/octave/octave_packages/image-2.18.2/iptcheckmap.m  pass    2/2    [ 0.004s /  0.004s]
  ..nv/share/octave/octave_packages/image-2.18.2/iptnum2ordinal.m  pass    7/7    [ 0.010s /  0.010s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/iradon.m  pass   35/35   [ 2.154s /  2.150s]
  ..e-10.3.0-env/share/octave/octave_packages/image-2.18.2/isbw.m  pass   16/16   [ 0.038s /  0.038s]
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/isgray.m  pass   16/16   [ 0.039s /  0.039s]
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/isind.m  pass   10/10   [ 0.023s /  0.023s]
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/isrgb.m  pass   10/10   [ 0.023s /  0.023s]
  ...0-env/share/octave/octave_packages/image-2.18.2/lab2double.m  pass    1/1    [ 0.013s /  0.013s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/lab2rgb.m  pass   24/24   [ 0.059s /  0.059s]
  ...0-env/share/octave/octave_packages/image-2.18.2/lab2single.m  pass    1/1    [ 0.012s /  0.012s]
  ...0-env/share/octave/octave_packages/image-2.18.2/lab2uint16.m  pass    1/1    [ 0.013s /  0.013s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/lab2uint8.m  pass    1/1    [ 0.013s /  0.013s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/lab2xyz.m  pass   24/24   [ 0.055s /  0.055s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/label2rgb.m  pass    9/9    [ 0.020s /  0.020s]
  ..0-env/share/octave/octave_packages/image-2.18.2/labelmatrix.m  pass    1/1    [ 0.004s /  0.004s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/makelut.m  pass    5/5    [ 1.086s /  1.086s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/mat2gray.m  pass    7/7    [ 0.021s /  0.021s]
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/mean2.m  pass    6/6    [ 0.016s /  0.016s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/medfilt2.m  pass    8/8    [ 0.039s /  0.039s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/montage.m  pass    0/2    [ 0.012s /  0.012s]
                                                                   FAIL    2
  ...3.0-env/share/octave/octave_packages/image-2.18.2/nlfilter.m  pass   11/11   [ 2.651s /  2.651s]
  ...0-env/share/octave/octave_packages/image-2.18.2/normxcorr2.m  pass   10/10   [ 0.405s /  0.405s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/ntsc2rgb.m  pass   22/22   [ 0.051s /  0.051s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/ordfilt2.m  pass    1/1    [ 0.018s /  0.018s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/ordfiltn.m  pass    8/8    [ 0.026s /  0.026s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/otf2psf.m  pass   17/17   [ 0.048s /  0.047s]
  ...0-env/share/octave/octave_packages/image-2.18.2/otsuthresh.m  pass   25/25   [ 0.092s /  0.092s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/padarray.m  pass   26/26   [ 0.209s /  0.209s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/poly2mask.m  pass    7/7    [ 0.030s /  0.030s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/psf2otf.m  pass   15/15   [ 0.038s /  0.038s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/qtdecomp.m  pass   11/11   [ 0.038s /  0.038s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/qtgetblk.m  pass    3/3    [ 0.032s /  0.032s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/qtsetblk.m  pass    3/3    [ 0.012s /  0.012s]
  ..-10.3.0-env/share/octave/octave_packages/image-2.18.2/radon.m  pass    6/6    [ 0.012s /  0.012s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/rangefilt.m  pass    2/2    [ 0.025s /  0.025s]
  ..0-env/share/octave/octave_packages/image-2.18.2/regionprops.m  pass   86/87   [ 0.813s /  0.815s]
                                                (expected failure) XFAIL   1
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/rgb2lab.m  pass   26/26   [ 0.063s /  0.063s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/rgb2ntsc.m  pass   18/18   [ 0.047s /  0.047s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/rgb2xyz.m  pass   25/25   [ 0.054s /  0.054s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/rgb2ycbcr.m  pass    3/3    [ 0.011s /  0.011s]
  ...3.0-env/share/octave/octave_packages/image-2.18.2/roicolor.m  pass    3/3    [ 0.009s /  0.009s]
  ..e-10.3.0-env/share/octave/octave_packages/image-2.18.2/std2.m  pass    7/7    [ 0.041s /  0.041s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/stdfilt.m  pass    2/2    [ 0.037s /  0.037s]
  ...0-env/share/octave/octave_packages/image-2.18.2/stretchlim.m  pass   45/45   [ 0.144s /  0.144s]
  ...0-env/share/octave/octave_packages/image-2.18.2/viscircles.m  pass    7/7    [ 0.293s /  0.293s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/wiener2.m  pass   27/27   [ 0.106s /  0.106s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/xyz2lab.m  pass   22/22   [ 0.051s /  0.051s]
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/xyz2rgb.m  pass   23/23   [ 0.052s /  0.052s]
  ..3.0-env/share/octave/octave_packages/image-2.18.2/ycbcr2rgb.m  pass    2/2    [ 0.006s /  0.006s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [ 235.1s /   47.5s]
Failure Summary:

  ..ckages/image-2.18.2/x86_64-pc-linux-gnu-api-v60/bwdist.cc-tst  pass   11/13
                                                (expected failure) XFAIL   2
  ..ges/image-2.18.2/x86_64-pc-linux-gnu-api-v60/watershed.cc-tst  pass    7/9
                                                (expected failure) XFAIL   2
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/bwmorph.m  pass   20/22
                                                (expected failure) XFAIL   2
  ...0-env/share/octave/octave_packages/image-2.18.2/colorangle.m  pass   20/21
                                                (expected failure) XFAIL   1
  ..e-10.3.0-env/share/octave/octave_packages/image-2.18.2/edge.m  pass   22/24
                                                (expected failure) XFAIL   2
  ..3.0-env/share/octave/octave_packages/image-2.18.2/grayslice.m  pass   22/23
                                                (expected failure) XFAIL   1
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/histeq.m  pass    7/22
                                                (expected failure) XFAIL  15
  ..-env/share/octave/octave_packages/image-2.18.2/imattributes.m  pass    4/5
                                                (expected failure) XFAIL   1
  ..10.3.0-env/share/octave/octave_packages/image-2.18.2/imfuse.m  pass   51/53
                                                (expected failure) XFAIL   2
  ..3.0-env/share/octave/octave_packages/image-2.18.2/impyramid.m  pass    1/4
                                                (expected failure) XFAIL   3
  ...3.0-env/share/octave/octave_packages/image-2.18.2/imrotate.m  pass    5/6
                                                (expected failure) XFAIL   1
  ..3.0-env/share/octave/octave_packages/image-2.18.2/imsharpen.m  pass   18/20
                                                (expected failure) XFAIL   2
  ...0-env/share/octave/octave_packages/image-2.18.2/imshowpair.m  pass   10/11
                                                                   FAIL    1
  ..0.3.0-env/share/octave/octave_packages/image-2.18.2/montage.m  pass    0/2
                                                                   FAIL    2
  ..0-env/share/octave/octave_packages/image-2.18.2/regionprops.m  pass   86/87
                                                (expected failure) XFAIL   1

Summary:

  PASS                             2343
  FAIL                                3
  XFAIL (expected failure)           35
```

All failures are because the test environment lacks OpenGL. Example from `fntests.log` below:

```
>>>>> processing /nix/store/ydxnq9m0wb7bb8ajinyk83k743d28vqp-octave-10.3.0-env/share/octave/octave_packages/image-2.18.2/montage.m
***** test
 im = uint8 (ones (2, 2, 1, 5)) .* reshape ([1 2 3 4 5], [1 1 1 5]);
 cdata = montage_cdata (im);
 expected = uint8 ([
   1 1 2 2 3 3
   1 1 2 2 3 3
   4 4 5 5 0 0
   4 4 5 5 0 0
 ]);
 assert (cdata, expected)
!!!!! test failed
unable to plot due to insufficient OpenGL support
***** test
 im = uint8 (ones (2, 4, 1, 6)) .* reshape ([1 2 3 4 5 6], [1 1 1 6]);
 cdata = montage_cdata (im);
 expected = uint8 ([
   1 1 1 1 2 2 2 2
   1 1 1 1 2 2 2 2
   3 3 3 3 4 4 4 4
   3 3 3 3 4 4 4 4
   5 5 5 5 6 6 6 6
   5 5 5 5 6 6 6 6
 ]);
 assert (cdata, expected)
!!!!! test failed
unable to plot due to insufficient OpenGL support
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
