From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.image: 2.16.1 -> 2.18.1
Date: Sun, 30 Nov 2025 05:25:40 +0000
Message-ID: <436671.c3592212893@nixpkgs.nixlore.dev>
In-Reply-To: <436671@nixpkgs.nixlore.dev>
References: <436671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436671#issuecomment-3592212893
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
esting functions in package 'image':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ..share/octave/octave_packages/image-2.18.1/@imref2d/contains.m  pass   10/10   [ 0.019s /  0.019s]
  ../share/octave/octave_packages/image-2.18.1/@imref2d/imref2d.m  pass   32/32   [ 0.068s /  0.068s]
  ..tave/octave_packages/image-2.18.1/@imref2d/intrinsicToWorld.m  pass    9/9    [ 0.011s /  0.011s]
  ..are/octave/octave_packages/image-2.18.1/@imref2d/sizesMatch.m  pass    6/6    [ 0.014s /  0.014s]
  ..tave/octave_packages/image-2.18.1/@imref2d/worldToIntrinsic.m  pass    7/7    [ 0.008s /  0.008s]
  ..tave/octave_packages/image-2.18.1/@imref2d/worldToSubscript.m  pass    7/7    [ 0.008s /  0.008s]
  ..share/octave/octave_packages/image-2.18.1/@imref3d/contains.m  pass   11/11   [ 0.015s /  0.015s]
  ../share/octave/octave_packages/image-2.18.1/@imref3d/imref3d.m  pass   37/37   [ 0.085s /  0.085s]
  ..tave/octave_packages/image-2.18.1/@imref3d/intrinsicToWorld.m  pass   13/13   [ 0.021s /  0.021s]
  ..tave/octave_packages/image-2.18.1/@imref3d/worldToIntrinsic.m  pass   10/10   [ 0.015s /  0.015s]
  ..tave/octave_packages/image-2.18.1/@imref3d/worldToSubscript.m  pass   11/11   [ 0.017s /  0.017s]
  ..-env/share/octave/octave_packages/image-2.18.1/@strel/strel.m  pass   28/28   [ 0.074s /  0.074s]
  ..18.1/x86_64-pc-linux-gnu-api-v60/__spatial_filtering__.cc-tst  pass   18/18   [ 0.022s /  0.022s]
  ..es/image-2.18.1/x86_64-pc-linux-gnu-api-v60/bwconncomp.cc-tst  pass   11/11   [ 0.032s /  0.032s]
  ..ckages/image-2.18.1/x86_64-pc-linux-gnu-api-v60/bwdist.cc-tst  pass   11/13   [ 0.033s /  0.033s]
                                                (expected failure) XFAIL   2
  ..ckages/image-2.18.1/x86_64-pc-linux-gnu-api-v60/bwfill.cc-tst  pass   10/10   [ 0.017s /  0.017s]
  ..ages/image-2.18.1/x86_64-pc-linux-gnu-api-v60/bwlabeln.cc-tst  pass   23/23   [ 0.043s /  0.043s]
  ..kages/image-2.18.1/x86_64-pc-linux-gnu-api-v60/conndef.cc-tst  pass   42/42   [ 0.031s /  0.031s]
  ..ge-2.18.1/x86_64-pc-linux-gnu-api-v60/graycomatrix_old.cc-tst  pass    2/2    [ 0.004s /  0.004s]
  ..es/image-2.18.1/x86_64-pc-linux-gnu-api-v60/hough_line.cc-tst  pass    1/1    [ 0.004s /  0.004s]
  ..kages/image-2.18.1/x86_64-pc-linux-gnu-api-v60/imerode.cc-tst  pass   19/19   [ 1.513s /  1.513s]
  ..image-2.18.1/x86_64-pc-linux-gnu-api-v60/imreconstruct.cc-tst  pass    9/9    [19.640s / 19.645s]
  ..ckages/image-2.18.1/x86_64-pc-linux-gnu-api-v60/intlut.cc-tst  pass   13/13   [ 0.011s /  0.011s]
  ..ges/image-2.18.1/x86_64-pc-linux-gnu-api-v60/watershed.cc-tst  pass    7/9    [ 0.029s /  0.029s]
                                                (expected failure) XFAIL   2
  ..0-env/share/octave/octave_packages/image-2.18.1/adaptthresh.m  pass   13/13   [ 0.062s /  0.061s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/affine2d.m  pass   18/18   [ 0.026s /  0.026s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/affine3d.m  pass    8/8    [ 0.018s /  0.018s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/applylut.m  pass    3/3    [ 0.016s /  0.016s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/axes2pix.m  pass   21/21   [ 0.022s /  0.022s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/bestblk.m  pass   12/12   [ 0.013s /  0.013s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/blockproc.m  pass   13/13   [ 0.023s /  0.023s]
  ...0-env/share/octave/octave_packages/image-2.18.1/bwareafilt.m  pass    8/8    [ 0.043s /  0.043s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/bweuler.m  pass    3/3    [ 0.007s /  0.007s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/bwhitmiss.m  pass    1/1    [ 0.005s /  0.005s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/bwmorph.m  pass   20/22   [ 0.086s /  0.086s]
                                                (expected failure) XFAIL   2
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/bwpack.m  pass   12/12   [ 0.010s /  0.010s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/bwperim.m  pass    9/9    [ 0.030s /  0.030s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/bwselect.m  pass    5/5    [ 0.016s /  0.016s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/bwunpack.m  pass   15/15   [ 0.017s /  0.017s]
  ..-env/share/octave/octave_packages/image-2.18.1/checkerboard.m  pass   14/14   [ 0.041s /  0.041s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/col2im.m  pass   15/15   [ 0.027s /  0.027s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/colfilt.m  pass    1/1    [ 0.004s /  0.004s]
  ...0-env/share/octave/octave_packages/image-2.18.1/colorangle.m  pass   20/21   [ 0.034s /  0.034s]
                                                (expected failure) XFAIL   1
  ...2.0-env/share/octave/octave_packages/image-2.18.1/cp2tform.m  pass    7/7    [ 0.269s /  0.244s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/deconvwnr.m  pass   27/27   [ 0.064s /  0.063s]
  ..e-10.2.0-env/share/octave/octave_packages/image-2.18.1/edge.m  pass   22/24   [ 0.209s /  0.210s]
                                                (expected failure) XFAIL   2
  ..2.0-env/share/octave/octave_packages/image-2.18.1/edgetaper.m  pass    2/2    [ 0.008s /  0.008s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/entropy.m  pass   10/10   [ 0.032s /  0.032s]
  ..0-env/share/octave/octave_packages/image-2.18.1/entropyfilt.m  pass    3/3    [ 0.023s /  0.023s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/fftconv2.m  pass    2/2    [ 0.026s /  0.026s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/fftconvn.m  pass   11/11   [ 2.338s /  1.984s]
  ...0-env/share/octave/octave_packages/image-2.18.1/findbounds.m  pass    1/1    [ 0.006s /  0.006s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/fspecial.m  pass   16/16   [ 0.996s /  0.996s]
  ..share/octave/octave_packages/image-2.18.1/getrangefromclass.m  pass    7/7    [ 0.010s /  0.010s]
  ..-env/share/octave/octave_packages/image-2.18.1/graycomatrix.m graycomatrix has been re-written. If you want the previous version, please run graycomatrix_old
 pass   36/36   [ 0.247s /  0.247s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/grayslice.m  pass   22/23   [ 0.080s /  0.080s]
                                                (expected failure) XFAIL   1
  ...0-env/share/octave/octave_packages/image-2.18.1/graythresh.m  pass   12/12   [ 0.343s /  0.343s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/histeq.m  pass    7/22   [ 0.059s /  0.059s]
                                                (expected failure) XFAIL  15
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/hough.m  pass   18/18   [ 0.056s /  0.056s]
  ...0-env/share/octave/octave_packages/image-2.18.1/houghlines.m  pass   34/34   [ 0.085s /  0.085s]
  ...0-env/share/octave/octave_packages/image-2.18.1/houghpeaks.m  pass   34/34   [ 0.093s /  0.093s]
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/im2bw.m  pass   14/14   [ 0.029s /  0.029s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/im2col.m  pass   28/28   [ 0.040s /  0.040s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/im2int16.m  pass    9/9    [ 0.008s /  0.008s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/im2single.m  pass   12/12   [ 0.014s /  0.014s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/im2uint16.m  pass   16/16   [ 0.012s /  0.012s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/im2uint8.m  pass   19/19   [ 0.014s /  0.014s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/imabsdiff.m  pass    6/6    [ 0.007s /  0.007s]
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/imadd.m  pass    6/6    [ 0.007s /  0.007s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imadjust.m  pass   36/36   [ 0.170s /  0.170s]
  ..env/share/octave/octave_packages/image-2.18.1/imapplymatrix.m  pass   39/39   [ 0.044s /  0.044s]
  ..-env/share/octave/octave_packages/image-2.18.1/imattributes.m Fontconfig error: Cannot load default config file: No such file: (null)
 pass    4/5    [ 0.326s /  0.336s]
                                                (expected failure) XFAIL   1
  ..0-env/share/octave/octave_packages/image-2.18.1/imbilatfilt.m  pass   37/37   [ 0.084s /  0.084s]
  ...0-env/share/octave/octave_packages/image-2.18.1/imbinarize.m  pass   19/19   [ 0.061s /  0.061s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imbothat.m  pass    8/8    [ 0.017s /  0.017s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/imboxfilt.m  pass   84/84   [ 0.107s /  0.107s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imcast.m  pass   10/10   [ 0.018s /  0.018s]
  ..env/share/octave/octave_packages/image-2.18.1/imclearborder.m  pass    2/2    [ 0.011s /  0.011s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/imclose.m  pass    5/5    [ 0.011s /  0.011s]
  ..-env/share/octave/octave_packages/image-2.18.1/imcomplement.m  pass   14/14   [ 0.012s /  0.012s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imcrop.m  pass    9/9    [ 0.035s /  0.035s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imdivide.m  pass    6/6    [ 0.007s /  0.007s]
  ..env/share/octave/octave_packages/image-2.18.1/imextendedmax.m  pass   21/21   [ 0.028s /  0.028s]
  ..env/share/octave/octave_packages/image-2.18.1/imextendedmin.m  pass   21/21   [ 0.030s /  0.030s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imfill.m  pass   21/21   [ 0.068s /  0.068s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imfilter.m  pass    3/3    [ 0.020s /  0.020s]
  ..env/share/octave/octave_packages/image-2.18.1/imfindcircles.m  pass   39/39   [ 0.412s /  0.412s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imfuse.m  pass   51/53   [ 0.146s /  0.147s]
                                                (expected failure) XFAIL   2
  ..0-env/share/octave/octave_packages/image-2.18.1/imgaussfilt.m  pass   65/65   [ 0.085s /  0.086s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/imgetfile.m  pass    1/1    [ 0.002s /  0.002s]
  ...0-env/share/octave/octave_packages/image-2.18.1/imgradient.m  pass    1/1    [ 0.009s /  0.009s]
  ..-env/share/octave/octave_packages/image-2.18.1/imgradientxy.m  pass    1/1    [ 0.013s /  0.013s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imhist.m  pass    5/5    [ 0.014s /  0.014s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imhmax.m  pass   21/21   [ 0.026s /  0.026s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imhmin.m  pass   21/21   [ 0.028s /  0.028s]
  ..0-env/share/octave/octave_packages/image-2.18.1/imimposemin.m  pass   22/22   [ 0.027s /  0.027s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/imlincomb.m  pass    5/5    [ 0.006s /  0.006s]
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/immse.m  pass    6/6    [ 0.008s /  0.008s]
  ...0-env/share/octave/octave_packages/image-2.18.1/immultiply.m  pass    5/5    [ 0.006s /  0.006s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/imnoise.m  pass    7/7    [ 0.021s /  0.021s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imopen.m  pass    5/5    [ 0.012s /  0.012s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/impixel.m  pass    9/9    [ 0.023s /  0.023s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/impyramid.m  pass    1/4    [ 0.051s /  0.051s]
                                                (expected failure) XFAIL   3
  ...0-env/share/octave/octave_packages/image-2.18.1/imquantize.m  pass    8/8    [ 0.021s /  0.021s]
  ..env/share/octave/octave_packages/image-2.18.1/imregionalmax.m  pass    2/2    [ 0.008s /  0.008s]
  ..env/share/octave/octave_packages/image-2.18.1/imregionalmin.m  pass    3/3    [ 0.016s /  0.016s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/imremap.m  pass    1/1    [ 0.016s /  0.016s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imresize.m  pass   17/17   [ 0.345s /  0.346s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imrotate.m  pass    5/6    [ 0.288s /  0.287s]
                                                (expected failure) XFAIL   1
  ..2.0-env/share/octave/octave_packages/image-2.18.1/imsharpen.m  pass   18/20   [ 0.065s /  0.066s]
                                                (expected failure) XFAIL   2
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/imshear.m  pass   17/17   [ 0.016s /  0.016s]
  ...0-env/share/octave/octave_packages/image-2.18.1/imshowpair.m Insufficient GL support
 pass   10/11   [ 0.023s /  0.024s]
                                                                   FAIL    1
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imsmooth.m  pass    1/1    [ 0.653s /  0.653s]
  ...0-env/share/octave/octave_packages/image-2.18.1/imsubtract.m  pass    8/8    [ 0.010s /  0.010s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imtophat.m  pass    8/8    [ 0.019s /  0.019s]
  ..0-env/share/octave/octave_packages/image-2.18.1/imtransform.m  pass   12/12   [ 0.341s /  0.309s]
  ..0-env/share/octave/octave_packages/image-2.18.1/imtranslate.m  pass    1/1    [ 0.006s /  0.006s]
  ...0-env/share/octave/octave_packages/image-2.18.1/insertText.m  pass   18/19   [ 0.043s /  0.043s]
                                                                   FAIL    1
  ..env/share/octave/octave_packages/image-2.18.1/integralImage.m  pass   10/10   [ 0.018s /  0.018s]
  ..nv/share/octave/octave_packages/image-2.18.1/integralImage3.m  pass   13/13   [ 0.019s /  0.019s]
  ..0-env/share/octave/octave_packages/image-2.18.1/iptcheckmap.m  pass    2/2    [ 0.003s /  0.003s]
  ..nv/share/octave/octave_packages/image-2.18.1/iptnum2ordinal.m  pass    7/7    [ 0.007s /  0.007s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/iradon.m  pass   35/35   [ 1.550s /  1.551s]
  ..e-10.2.0-env/share/octave/octave_packages/image-2.18.1/isbw.m  pass   16/16   [ 0.022s /  0.022s]
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/isgray.m  pass   16/16   [ 0.023s /  0.023s]
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/isind.m  pass   10/10   [ 0.014s /  0.014s]
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/isrgb.m  pass   10/10   [ 0.014s /  0.014s]
  ...0-env/share/octave/octave_packages/image-2.18.1/lab2double.m  pass    1/1    [ 0.008s /  0.008s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/lab2rgb.m  pass   24/24   [ 0.037s /  0.037s]
  ...0-env/share/octave/octave_packages/image-2.18.1/lab2single.m  pass    1/1    [ 0.007s /  0.007s]
  ...0-env/share/octave/octave_packages/image-2.18.1/lab2uint16.m  pass    1/1    [ 0.008s /  0.008s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/lab2uint8.m  pass    1/1    [ 0.008s /  0.008s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/lab2xyz.m  pass   24/24   [ 0.033s /  0.033s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/label2rgb.m  pass    9/9    [ 0.013s /  0.013s]
  ..0-env/share/octave/octave_packages/image-2.18.1/labelmatrix.m  pass    1/1    [ 0.003s /  0.003s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/makelut.m  pass    5/5    [ 0.673s /  0.674s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/mat2gray.m  pass    7/7    [ 0.013s /  0.013s]
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/mean2.m  pass    6/6    [ 0.010s /  0.010s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/medfilt2.m  pass    8/8    [ 0.023s /  0.023s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/montage.m Insufficient GL support
Insufficient GL support
 pass    0/2    [ 0.010s /  0.011s]
                                                                   FAIL    2
  ...2.0-env/share/octave/octave_packages/image-2.18.1/nlfilter.m  pass   11/11   [ 1.861s /  1.861s]
  ...0-env/share/octave/octave_packages/image-2.18.1/normxcorr2.m  pass   10/10   [ 0.311s /  0.311s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/ntsc2rgb.m  pass   22/22   [ 0.032s /  0.032s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/ordfilt2.m  pass    1/1    [ 0.010s /  0.010s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/ordfiltn.m  pass    8/8    [ 0.016s /  0.016s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/otf2psf.m  pass   17/17   [ 0.030s /  0.031s]
  ...0-env/share/octave/octave_packages/image-2.18.1/otsuthresh.m  pass   25/25   [ 0.063s /  0.063s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/padarray.m  pass   26/26   [ 0.123s /  0.123s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/poly2mask.m  pass    7/7    [ 0.019s /  0.019s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/psf2otf.m  pass   15/15   [ 0.024s /  0.024s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/qtdecomp.m  pass   11/11   [ 0.024s /  0.024s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/qtgetblk.m  pass    3/3    [ 0.019s /  0.018s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/qtsetblk.m  pass    3/3    [ 0.008s /  0.008s]
  ..-10.2.0-env/share/octave/octave_packages/image-2.18.1/radon.m  pass    6/6    [ 0.008s /  0.008s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/rangefilt.m  pass    2/2    [ 0.014s /  0.014s]
  ..0-env/share/octave/octave_packages/image-2.18.1/regionprops.m  pass   86/87   [ 0.504s /  0.504s]
                                                (expected failure) XFAIL   1
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/rgb2lab.m  pass   26/26   [ 0.039s /  0.039s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/rgb2ntsc.m  pass   18/18   [ 0.029s /  0.029s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/rgb2xyz.m  pass   25/25   [ 0.033s /  0.033s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/rgb2ycbcr.m  pass    3/3    [ 0.010s /  0.010s]
  ...2.0-env/share/octave/octave_packages/image-2.18.1/roicolor.m  pass    3/3    [ 0.006s /  0.006s]
  ..e-10.2.0-env/share/octave/octave_packages/image-2.18.1/std2.m  pass    7/7    [ 0.024s /  0.024s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/stdfilt.m  pass    2/2    [ 0.022s /  0.022s]
  ...0-env/share/octave/octave_packages/image-2.18.1/stretchlim.m  pass   45/45   [ 0.085s /  0.085s]
  ...0-env/share/octave/octave_packages/image-2.18.1/viscircles.m  pass    7/7    [ 0.200s /  0.200s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/wiener2.m  pass   27/27   [ 0.065s /  0.065s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/xyz2lab.m  pass   22/22   [ 0.032s /  0.032s]
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/xyz2rgb.m  pass   23/23   [ 0.031s /  0.031s]
  ..2.0-env/share/octave/octave_packages/image-2.18.1/ycbcr2rgb.m  pass    2/2    [ 0.004s /  0.004s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [  37.6s /   37.2s]
Failure Summary:

  ..ckages/image-2.18.1/x86_64-pc-linux-gnu-api-v60/bwdist.cc-tst  pass   11/13
                                                (expected failure) XFAIL   2
  ..ges/image-2.18.1/x86_64-pc-linux-gnu-api-v60/watershed.cc-tst  pass    7/9
                                                (expected failure) XFAIL   2
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/bwmorph.m  pass   20/22
                                                (expected failure) XFAIL   2
  ...0-env/share/octave/octave_packages/image-2.18.1/colorangle.m  pass   20/21
                                                (expected failure) XFAIL   1
  ..e-10.2.0-env/share/octave/octave_packages/image-2.18.1/edge.m  pass   22/24
                                                (expected failure) XFAIL   2
  ..2.0-env/share/octave/octave_packages/image-2.18.1/grayslice.m  pass   22/23
                                                (expected failure) XFAIL   1
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/histeq.m  pass    7/22
                                                (expected failure) XFAIL  15
  ..-env/share/octave/octave_packages/image-2.18.1/imattributes.m  pass    4/5
                                                (expected failure) XFAIL   1
  ..10.2.0-env/share/octave/octave_packages/image-2.18.1/imfuse.m  pass   51/53
                                                (expected failure) XFAIL   2
  ..2.0-env/share/octave/octave_packages/image-2.18.1/impyramid.m  pass    1/4
                                                (expected failure) XFAIL   3
  ...2.0-env/share/octave/octave_packages/image-2.18.1/imrotate.m  pass    5/6
                                                (expected failure) XFAIL   1
  ..2.0-env/share/octave/octave_packages/image-2.18.1/imsharpen.m  pass   18/20
                                                (expected failure) XFAIL   2
  ...0-env/share/octave/octave_packages/image-2.18.1/imshowpair.m  pass   10/11
                                                                   FAIL    1
  ...0-env/share/octave/octave_packages/image-2.18.1/insertText.m  pass   18/19
                                                                   FAIL    1
  ..0.2.0-env/share/octave/octave_packages/image-2.18.1/montage.m  pass    0/2
                                                                   FAIL    2
  ..0-env/share/octave/octave_packages/image-2.18.1/regionprops.m  pass   86/87
                                                (expected failure) XFAIL   1

Summary:

  PASS                             2342
  FAIL                                4
  XFAIL (expected failure)           35

See the file /home/karljoad/Repos/nixpkgs/fntests.log for additional details.

XFAIL items are known bugs or expected failures.
Bug report numbers may be found in the log file
```
